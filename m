From: "BashBandito" <BashBandito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Betterbird conflicts with Thunderbird when both running simultaneously
Date: Sun, 04 Aug 2024 00:18:45 +0000
Message-ID: <331914.c2267211707@nixpkgs.nixlore.dev>
In-Reply-To: <331914@nixpkgs.nixlore.dev>
References: <331914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331914#issuecomment-2267211707
X-GitHub-Login: BashBandito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's the error that shows up when you try to launch two separate processes with the _same_ profile. It seems like something is going wrong in profile selection. Just to clarify, these are the steps your are taking to launch each application _after_ both profiles have been created, right?
> 
> 1. Open `thunderbird`, "Choose User Profile" dialog appears
> 2. Uncheck "Use the selected profile without asking at startup"
> 3. Click your thunderbird profile then "Start Thunderbird"
> 4. Open `betterbird`, "Choose User Profile" dialog appears
> 5. Click your betterbird profile, then "Start Betterbird"

I literally did that by chance a second before you sent this reply.

Now they seem to launch together, which is a relief. Thanks for helping.

That makes me wonder, though, will I be able to use home-manager to create a modified desktop entry? The purpose being to add the profile variable to the 'exec' line so it launches the proper profile when I click the apps icon in my icons only taskbar in KDE? Hoping to avoid the profile manager prompt when launching the app.
