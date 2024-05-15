From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_VST2_plugins_from_nixpkgs_can=E2=80=99t_be_opened_in_Ardour?=
Date: Wed, 15 May 2024 21:50:59 +0000
Message-ID: <310307.c2113512896@nixpkgs.nixlore.dev>
In-Reply-To: <310307@nixpkgs.nixlore.dev>
References: <310307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310307#issuecomment-2113512896
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested with `rnnoise-plugin` and `helm` and I was able to see both of those, but I'm able to reproduce other vst2 plugins (like LSP) not showing. Could it be that they're not in ardour's vst2 scan path?

![image](https://github.com/NixOS/nixpkgs/assets/24578572/5425c434-f5aa-49cf-b45f-47d1ac5fb67b)
