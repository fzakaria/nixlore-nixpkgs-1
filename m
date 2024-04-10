From: "septem9er" <septem9er@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ffmpeg > 6.0 should have oneVPL enabled
Date: Wed, 10 Apr 2024 10:11:00 +0000
Message-ID: <303074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303074
X-GitHub-Login: septem9er
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ffmpeg has enabled oneVPL support starting from Version 6.0 ([Changelog](https://git.ffmpeg.org/gitweb/ffmpeg.git/blob/HEAD:/Changelog)).

Therefore I think that the NixOS Package should follow this, and build ffmpeg_6 with:
```
withVpl = true;
withMfx = false; # cannot be enabled together with oneVPL
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303074
