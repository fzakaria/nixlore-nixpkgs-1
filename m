From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: borgbackup: periodic timers that for machines that are often suspended?
Date: Thu, 11 Apr 2024 10:19:15 +0000
Message-ID: <303322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303322
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the borgbackup `jobs.<name>.startAt = "daily"` settings translates to a `timerConfig.OnCalendar` that will perform a backup daily at exactly 00:00. However, when the machine happens to be suspended at that time, as might be common for a laptop, the backup won't happen at all on those days.

It might be interesting to have an option that does periodic backups, but also takes into account the fact that the machine might not always be on?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303322
