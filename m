From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: add darwin support
Date: Tue, 27 Jan 2026 17:19:52 +0000
Message-ID: <420528.c3806468068@nixpkgs.nixlore.dev>
In-Reply-To: <420528@nixpkgs.nixlore.dev>
References: <420528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420528#issuecomment-3806468068
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this compiling again.  Is anyone able to test it?  Cc: @speelbarrow

The export test appears to be broken:

```
       > ERROR: Cannot export project with preset "build" due to configuration errors:
       > Warning: Notarization is disabled. The exported project will be blocked by Gatekeeper if it's downloaded from an unknown source.
       > Code signing: Using ad-hoc signature. The exported project will be blocked by Gatekeeper
       > Code signing: Xcode command line tools are not installed.
       >
       >    at: _fs_changed (editor/editor_node.cpp:1332)
       > ERROR: Project export for preset "build" failed.
       >    at: _fs_changed (editor/editor_node.cpp:1348)
```

but I can work on that in the meantime
