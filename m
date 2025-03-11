From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Tue, 11 Mar 2025 06:34:16 +0000
Message-ID: <388735.rc1988496575@nixpkgs.nixlore.dev>
In-Reply-To: <388735.patch.b457279ba3e7@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.patch.b457279ba3e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r1988496575
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trl/default.nix b/pkgs/development/python-modules/trl/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  pythonImportsCheck = [ "trl" ];
> +
> +  meta = with lib; {
> +    description = "Train transformer language models with reinforcement learning.";
> +    homepage = "https://github.com/huggingface/trl";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ hoh ];
> +  };

```suggestion
  meta = {
    description = "Train transformer language models with reinforcement learning";
    homepage = "https://github.com/huggingface/trl";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ hoh ];
  };
```
