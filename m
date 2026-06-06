From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasma-panel-colorizer: fix presets not being listed
Date: Sat, 06 Jun 2026 17:26:22 +0000
Message-ID: <383192.c4639835954@nixpkgs.nixlore.dev>
In-Reply-To: <383192@nixpkgs.nixlore.dev>
References: <383192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383192#issuecomment-4639835954
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 383192 --package plasma-panel-colorizer`
Commit: `4a642c12b1ecf6e1ff22e7bc994036545cc3c5ab`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- plasma-panel-colorizer

---

Error logs: `x86_64-linux`

plasma-panel-colorizer
<pre>Running phase: qtPreHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;qtPreHook&quot; }
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/5xn4bbwgk2yhgpkafzbyf5ml7bg9wzjn-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/v8b21khaw3z23n0ywaafy6dd1w369l2h-use-dbus-service-directly.patch
patching file package/contents/ui/DBusServiceModel.qml
Hunk #1 FAILED at 14.
1 out of 1 hunk FAILED -- saving rejects to file package/contents/ui/DBusServiceModel.qml.rej</pre>
