From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazaar: init at 0.5.10
Date: Sun, 07 Sep 2025 16:20:38 +0000
Message-ID: <415884.c3263884672@nixpkgs.nixlore.dev>
In-Reply-To: <415884@nixpkgs.nixlore.dev>
References: <415884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415884#issuecomment-3263884672
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting this error when clicking the run button on installed applications from bazaar both in the flatpak and the nixpkgs port, exit status 256 is just exit status 1 in C which is possibly that it can't find a binary it needs to execute? (just wondering here)

https://github.com/user-attachments/assets/7e4fc2b8-dea6-43d4-b287-054073bf4e5a

and when running bazaar flatpak itself, though it may just be because two instances of bazaar can't run at the same time (the error message should be less technical then).

https://github.com/user-attachments/assets/f632447d-b0b7-4b7e-93a5-8a64f323de83
