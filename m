From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian-export: 23.12.0 -> 25.3.0
Date: Fri, 29 Nov 2024 21:38:30 +0000
Message-ID: <358603.c2508683264@nixpkgs.nixlore.dev>
In-Reply-To: <358603@nixpkgs.nixlore.dev>
References: <358603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358603#issuecomment-2508683264
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting some errors when exporting

```
Caused by:
   0: Failed to decode YAML frontmatter in '/home/toma/my-notes/path/to/some/note.md'
   1: invalid type: sequence, expected a YAML mapping
```

Didn't get this before.
Might look into why this happens
