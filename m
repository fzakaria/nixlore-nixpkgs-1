From: "MatthewCash" <MatthewCash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Betterbird conflicts with Thunderbird when both running simultaneously
Date: Sun, 04 Aug 2024 00:15:38 +0000
Message-ID: <331914.c2267210809@nixpkgs.nixlore.dev>
In-Reply-To: <331914@nixpkgs.nixlore.dev>
References: <331914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331914#issuecomment-2267210809
X-GitHub-Login: MatthewCash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's the error that shows up when you try to launch two separate processes with the *same* profile. It seems like something is going wrong in profile selection. Just to clarify, these are the steps your are taking to launch each application *after* both profiles have been created, right?

1. Open `thunderbird`, "Choose User Profile" dialog appears
2. Uncheck "Use the selected profile without asking at startup"
3. Click your thunderbird profile then "Start Thunderbird"
4. Open `betterbird`, "Choose User Profile" dialog appears
5. Click your betterbird profile, then "Start Betterbird"
