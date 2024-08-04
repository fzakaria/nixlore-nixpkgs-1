From: "BashBandito" <BashBandito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Betterbird conflicts with Thunderbird when both running simultaneously
Date: Sun, 04 Aug 2024 00:08:26 +0000
Message-ID: <331914.c2267208507@nixpkgs.nixlore.dev>
In-Reply-To: <331914@nixpkgs.nixlore.dev>
References: <331914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331914#issuecomment-2267208507
X-GitHub-Login: BashBandito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After creating the second profile, when I launch either Thunderbird or Betterbird the profile manager asks which profile to start with and if I choose different profiles for each they can both be run at the same time and the data is different.
> 
> Are you doing anything special to manage your profiles? home-manager? And have you tried explicitly specifying the profile on the command line with `betterbird -P profile-name`?

Not using home-manager and nothing fancy. Just simply adding them to my config file in the user packages part.

I can manage to use the command line to pull up the profile manager for both to make new profiles, but I still can't get both to launch side by side.

Here's what I see:

![Screenshot_20240803_165929](https://github.com/user-attachments/assets/4ab0a5f3-f44d-40c7-a0dd-072a78f7be4a)
