From: "joshbuker" <joshbuker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_gnomeExtensions.pop-shell:_Keyboard_shortcuts_aren=E2=80=99?= =?utf-8?q?t_listed_in_settings?=
Date: Mon, 26 May 2025 21:43:17 +0000
Message-ID: <314969.c2910667503@nixpkgs.nixlore.dev>
In-Reply-To: <314969@nixpkgs.nixlore.dev>
References: <314969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314969#issuecomment-2910667503
X-GitHub-Login: joshbuker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cochaviz I'm trying to follow along with your solution, but I'm getting the following error:

```
The option `dconf' does not exist.
```

I've been bashing my head against this trying to figure it out, but haven't made much progress. Would you mind sharing how you integrate this with your configuration.nix so I can see where the missing pieces are?

**Edit:** Found https://github.com/cochaviz/nixos and am looking through it now... Like I guessed, you're using home-manager which is probably the missing piece.

**Edit 2:** I got a decent number of shortcuts working now, but super+t to bring up terminal does nothing, nor does super+ctrl+up/down. super+f opens files, and the super+up/down/left/right keys work as expected (along with super+o, etc).

**Edit 3:** Installing and enabling vertical workspaces fixed the workspace issues, still not sure what's up with super+t not starting a terminal. I tried installing gnome-terminal, but didn't fix anything. Also pop launcher shows applications properly but won't let me start anything and it says "unknown" for most applications.

![Image](https://github.com/user-attachments/assets/f8cf2f2c-e5e8-416d-89a3-26723205c74d)
