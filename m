From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beeper is not in the user's timezone
Date: Tue, 07 May 2024 00:59:25 +0000
Message-ID: <309683.c2097168137@nixpkgs.nixlore.dev>
In-Reply-To: <309683@nixpkgs.nixlore.dev>
References: <309683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309683#issuecomment-2097168137
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samfundev The messages on my system appear to be in the right timezone. To help us figure out the problem, do you have `time.timeZone` set in your config?

Also, is it for all beeper networks/bridges or just a specific one?


Lastly, can you paste the output from `timedatectl` on your system?
