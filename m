From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-cpp: init at 0.23.4
Date: Tue, 11 Mar 2025 15:01:03 +0000
Message-ID: <387939.rc1989493462@nixpkgs.nixlore.dev>
In-Reply-To: <387939.patch.0d8deee4c0b8@nixpkgs.nixlore.dev>
References: <387939@nixpkgs.nixlore.dev> <387939.patch.0d8deee4c0b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387939#discussion_r1989493462
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-cpp/default.nix b/pkgs/development/python-modules/tree-sitter-cpp/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  doCheck = false;
> +  pythonImportsCheck = [ "tree_sitter_cpp" ];
> +
> +  meta = with lib; {
> +    description = "C++ grammar for tree-sitter";
> +    homepage = "https://github.com/tree-sitter/tree-sitter-cpp";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ dadada ];

```suggestion
  meta = {
    description = "C++ grammar for tree-sitter";
    homepage = "https://github.com/tree-sitter/tree-sitter-cpp";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ dadada ];
```
