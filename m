From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filebrowser-quantum: init at 0.7.9-beta
Date: Fri, 08 Aug 2025 22:39:26 +0000
Message-ID: <418395.rc2264089439@nixpkgs.nixlore.dev>
In-Reply-To: <418395.patch.48599d00ee12@nixpkgs.nixlore.dev>
References: <418395@nixpkgs.nixlore.dev> <418395.patch.48599d00ee12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418395#discussion_r2264089439
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filebrowser-quantum/package.nix b/pkgs/by-name/fi/filebrowser-quantum/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    mv $out/bin/backend $out/bin/filebrowser
> +  '';
> +
> +  meta = with lib; {
> +    description = "FileBrowser Quantum provides an easy way to access and manage your files from the web";
> +    homepage = "https://github.com/gtsteffaniak/filebrowser";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ denperidge ];

```suggestion
  meta = {
    description = "FileBrowser Quantum provides an easy way to access and manage your files from the web";
    homepage = "https://github.com/gtsteffaniak/filebrowser";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ denperidge ];
```
with lib is outdate
