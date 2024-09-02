From: "MattedPlace" <MattedPlace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kanata
Date: Mon, 02 Sep 2024 13:58:12 +0000
Message-ID: <339015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339015
X-GitHub-Login: MattedPlace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build kanata

### Build log

```
My latest update broke kanata. It claims lib is missing.
error: attribute 'lib' missing

       at /nix/store/bd4fmzws6n5542khxbifbkr6nrygi232-source/nixos/modules/services/hardware/kanata.nix:118:13:

          117|           ${lib.optionalString (keyboard.port != null) "--port ${toString keyboard.port}"} \
          118|           ${utils.lib.escapeSystemdExecArgs keyboard.extraArgs}
             |             ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339015
