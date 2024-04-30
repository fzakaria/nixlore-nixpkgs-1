From: "getreu" <getreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jami panics when openig video
Date: Tue, 30 Apr 2024 07:48:35 +0000
Message-ID: <305947.c2084618838@nixpkgs.nixlore.dev>
In-Reply-To: <305947@nixpkgs.nixlore.dev>
References: <305947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305947#issuecomment-2084618838
X-GitHub-Login: getreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made some more tests with a friend: We managed to do video calls!

The following still crashes with a segfault: 

   Open settings -> Video

I have a very minimal system with i3. Can it be, that there is some GTK service missing, Jami relies on?
I had a similar issue with `scan2pdf`: The menu entry that opens the properties dialogue causes the application to crash.
