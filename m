From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libstudxml: init at 1.1.0-b.10+2
Date: Tue, 13 Feb 2024 17:32:47 +0000
Message-ID: <288616.rc1488307831@nixpkgs.nixlore.dev>
In-Reply-To: <288616.patch.72e6fd8a9c51@nixpkgs.nixlore.dev>
References: <288616@nixpkgs.nixlore.dev> <288616.patch.72e6fd8a9c51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288616#discussion_r1488307831
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libstudxml/package.nix b/pkgs/by-name/li/libstudxml/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  nativeBuildInputs = [ build2 ];
> +
> +  meta = {
> +    description = "A streaming XML pull parser and streaming XML serializer implementation for modern, standard C++";
> +    homepage = "https://www.codesynthesis.com/projects/libstudxml/";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ tomasajt ];
> +    platforms = lib.platforms.all;

```suggestion
  meta = with lib; {
    description = "A streaming XML pull parser and streaming XML serializer implementation for modern, standard C++";
    homepage = "https://www.codesynthesis.com/projects/libstudxml/";
    license = licenses.mit;
    maintainers = with maintainers; [ tomasajt ];
    platforms = platforms.all;
```
