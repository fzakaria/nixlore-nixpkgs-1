From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linphone recording does not work, possibly due to no mkv support in mediastreamer2
Date: Thu, 29 Feb 2024 19:56:35 +0000
Message-ID: <292373.c1971857732@nixpkgs.nixlore.dev>
In-Reply-To: <292373@nixpkgs.nixlore.dev>
References: <292373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292373#issuecomment-1971857732
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a glance, it looks like mediastreamer2 would need bcmatroska2 not the mkv libraries we have packaged…
