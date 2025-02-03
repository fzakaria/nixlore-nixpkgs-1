From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mkSettingsOption or mkConfigFileOption
Date: Mon, 03 Feb 2025 17:56:57 +0000
Message-ID: <379148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379148
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To my understanding, `*.settings` is the status quo [tm] for any config options that are to be dumped to any file, a successor to `extraConfig`. Since this is a general option and I think most software would have a configuration file it reads from, it would be neat to have this utility.

It could look something like `settings = mkSettingsOption <type> { example = { foo = "bar"; }; };`

Unsure what else should I explain/bikeshed, I think the use case of such a change sounds fairly simple to me. Opening this issue for hearing what folks have to say about this change.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/379148
