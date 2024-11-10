From: "HannesGitH" <HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cargo-tauri: 1.7.1-unstable-2024-08-16 -> 2.1.0
Date: Sun, 10 Nov 2024 21:28:50 +0000
Message-ID: <346277.c2466934501@nixpkgs.nixlore.dev>
In-Reply-To: <346277@nixpkgs.nixlore.dev>
References: <346277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346277#issuecomment-2466934501
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey, as i needed tauri 2 as well i forked your progress and started from there. its included in my pr: #355062 
which can be seen as a duplicate of this one, i just 
 - bumped the version further (2.1.0) and 
 -  removed the uneccessary cargo.lock (as it can be taken from src) 

 and wanted to share my progress (also, it has no conflicts ;))
