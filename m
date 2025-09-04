From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] softplan-websigner: init at 2.12.1
Date: Thu, 04 Sep 2025 09:22:39 +0000
Message-ID: <411972.rc2321404370@nixpkgs.nixlore.dev>
In-Reply-To: <411972.patch.08ac8e9b1a50@nixpkgs.nixlore.dev>
References: <411972@nixpkgs.nixlore.dev> <411972.patch.08ac8e9b1a50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411972#discussion_r2321404370
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/softplan-websigner/package.nix b/pkgs/by-name/so/softplan-websigner/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +  meta = with lib; {
> +    description = "Digital signature application with smart card support";
> +    homepage = "https://websigner.softplan.com.br/";
> +    license = licenses.unfree;
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with maintainers; [ daviaaze ];
> +    mainProgram = "websigner";
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];

```suggestion
  meta =  {
    description = "Digital signature application with smart card support";
    homepage = "https://websigner.softplan.com.br/";
    license = lib.licenses.unfree;
    platforms = [ "x86_64-linux" ];
    maintainers = with lib.maintainers; [ daviaaze ];
    mainProgram = "websigner";
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
```
