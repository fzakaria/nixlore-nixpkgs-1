From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.files-to-prompt: init at 0.4
Date: Tue, 05 Nov 2024 18:01:50 +0000
Message-ID: <349767.rc1829795098@nixpkgs.nixlore.dev>
In-Reply-To: <349767.patch.03160e29dabe@nixpkgs.nixlore.dev>
References: <349767@nixpkgs.nixlore.dev> <349767.patch.03160e29dabe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349767#discussion_r1829795098
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/files-to-prompt/default.nix b/pkgs/development/python-modules/files-to-prompt/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pythonImportsCheck = [ "files_to_prompt" ];
> +
> +  meta = with lib; {
> +    description = "Concatenate a directory full of files into a single prompt for use with LLMs";
> +    homepage = "https://github.com/simonw/files-to-prompt";
> +    changelog = "https://github.com/simonw/files-to-prompt/releases/tag/${version}";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ janschill ];

```suggestion
  meta = {
    description = "Concatenate a directory full of files into a single prompt for use with LLMs";
    homepage = "https://github.com/simonw/files-to-prompt";
    changelog = "https://github.com/simonw/files-to-prompt/releases/tag/${version}";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ janschill ];
```
