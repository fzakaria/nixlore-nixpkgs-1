From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopeed: init at 1.5.7
Date: Wed, 10 Jul 2024 21:13:29 +0000
Message-ID: <322431.c2221486164@nixpkgs.nixlore.dev>
In-Reply-To: <322431@nixpkgs.nixlore.dev>
References: <322431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322431#issuecomment-2221486164
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
Automatic merge went well; stopped before committing as requested
error:
       … while evaluating attribute 'gopeed'

         at /home/user/.cache/nixpkgs-review/pr-322431/nixpkgs/lib/attrsets.nix:984:14:

          983|     value:
          984|     { inherit name value; };
             |              ^
          985|

       … while evaluating attribute 'broken'

         at /nix/store/ff9wdwi8zn6f3wcfqk919fmn6pgrpapy-nixpkgs-review-2.10.5/lib/python3.11/site-packages/nixpkgs_review/nix/evalAttrs.nix:39:20:

           38|           {
           39|             inherit exists broken;
             |                    ^
           40|             path = if !broken then maybePath.value else null;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'zenity' missing

       at /home/user/.cache/nixpkgs-review/pr-322431/nixpkgs/pkgs/by-name/go/gopeed/package.nix:73:43:

           72|     makeWrapper $out/opt/gopeed/gopeed $out/bin/gopeed \
           73|       --prefix PATH : ${lib.makeBinPath [ gnome.zenity ]}
             |                                           ^
           74|     runHook postFixup
```
