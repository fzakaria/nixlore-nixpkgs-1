From: "Syndamia" <Syndamia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Laptop enters suspend even when in use
Date: Sat, 13 Jul 2024 11:20:40 +0000
Message-ID: <318397.c2226860536@nixpkgs.nixlore.dev>
In-Reply-To: <318397@nixpkgs.nixlore.dev>
References: <318397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318397#issuecomment-2226860536
X-GitHub-Login: Syndamia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for necrobumping, I had a similar issue to that of eliasp when using Firefox. In my case, the solution was to downgrade Firefox, it seems that newer versions (I don't know from which exactly, but it definitely doesn't happen with versions <=121.0) or a newer version of a dependency (of those newer firefox versions) causes the browser to not signal to the OS/DE when a video is playing.
