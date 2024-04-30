From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] horcrux: init at unstable-2023-09-19
Date: Tue, 30 Apr 2024 02:04:24 +0000
Message-ID: <307856.rc1584031897@nixpkgs.nixlore.dev>
In-Reply-To: <307856.patch.12b2f372c0d5@nixpkgs.nixlore.dev>
References: <307856@nixpkgs.nixlore.dev> <307856.patch.12b2f372c0d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307856#discussion_r1584031897
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/horcrux/package.nix b/pkgs/by-name/ho/horcrux/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/jesseduffield/horcrux";
> +    description = "Split your file into encrypted fragments so that you don't need to remember a passcode";
> +    maintainers = with maintainers; [ mh ];
> +    license = licenses.mit;
> +    mainProgram = "horcrux";
> +  };

```suggestion
  meta = {
    homepage = "https://github.com/jesseduffield/horcrux";
    description = "Split your file into encrypted fragments so that you don't need to remember a passcode";
    maintainers = with lib.maintainers; [ mh ];
    license = lib.licenses.mit;
    mainProgram = "horcrux";
  };
```

https://github.com/NixOS/nixpkgs/issues/208242
