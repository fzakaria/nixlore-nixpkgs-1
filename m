From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us-6.2.0.1855 fails to display "Schedule" window and sidebar stuck "Loading sidebar"
Date: Sun, 29 Sep 2024 07:12:02 +0000
Message-ID: <344931.c2381140701@nixpkgs.nixlore.dev>
In-Reply-To: <344931@nixpkgs.nixlore.dev>
References: <344931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344931#issuecomment-2381140701
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @nvdm,

6.0.2.4680 works for me. Both the schedule window and the sidebar load normally. But I received the "Your zoom version is too old. Please upgrade" message in one of my recent meetings.

6.2.0.1855 and 6.2.2.2028 have the issue described above. 

The only issue I have with 6.0.2 (has been there for quite some versions and I learned to work around it) is that the schedule dialog does not allow selecting time and dates until a time zone is selected. So I used to always start with the time zone and then everything worked as expected.

I wondered if Zoom expects some locale env setting or some other library to identify what is the system timezone, but never got around to solve it. The workaround was annoying but not terribly so.

I'm not on Wayland.
