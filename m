From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Sat, 05 Apr 2025 11:09:00 +0000
Message-ID: <396271.c2780665069@nixpkgs.nixlore.dev>
In-Reply-To: <396271@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#issuecomment-2780665069
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this look like the correct way to apply the changes? Let me know if any adjustments are needed. Thanks!

You can do it all at once. I hope this works, I always make mistakes with desktop entries and the only way to find out is just by trying I guess.

```bash
desktop-file-edit \
  --set-key=Exec --set-value=fdm \
  --set-key=Icon --set-value=freedownloadmanager \
  "$out/share/applications/freedownloadmanager.desktop"
```
