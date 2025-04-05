From: "scriptod911" <scriptod911@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Sat, 05 Apr 2025 14:23:03 +0000
Message-ID: <396271.c2780749370@nixpkgs.nixlore.dev>
In-Reply-To: <396271@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#issuecomment-2780749370
X-GitHub-Login: scriptod911
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @dtomvan, that QML cleanup tip is solid, 168M to 46M is a huge win and definitely lines up with the goal of keeping things lean.

Since @emaryn was okay with the general approach you suggested (swapping out the bundled libs), does dropping the bundled QML in postFixup sound reasonable too? feels like a natural follow-up, especially since we're already pulling in nixpkgs Qt/QML stack, no?

If that sounds okay, I can incorporate that extra rm command when I update the PR.
