From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arpwatch: init at 3.6
Date: Fri, 19 Apr 2024 10:47:49 +0000
Message-ID: <293208.rc1572187598@nixpkgs.nixlore.dev>
In-Reply-To: <293208.patch.56386d2dfce5@nixpkgs.nixlore.dev>
References: <293208@nixpkgs.nixlore.dev> <293208.patch.56386d2dfce5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293208#discussion_r1572187598
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arpwatch/package.nix b/pkgs/by-name/ar/arpwatch/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  buildInputs = [ libpcap system-sendmail ];
> +
> +  meta = with lib; {
> +    description = "Arpwatch tracks ethernet MAC addresses with their associated IP";
> +    homepage = "https://ee.lbl.gov/";
> +    license = licenses.bsd3;
> +    mainProgram = "arpwatch";
> +    maintainers = [ maintainers.nalves599 ];

```suggestion
    maintainers = with maintainers; [ nalves599 ];
```
