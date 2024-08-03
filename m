From: "MatthewCash" <MatthewCash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Betterbird conflicts with Thunderbird when both running simultaneously
Date: Sat, 03 Aug 2024 23:53:49 +0000
Message-ID: <331914.c2267203894@nixpkgs.nixlore.dev>
In-Reply-To: <331914@nixpkgs.nixlore.dev>
References: <331914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331914#issuecomment-2267203894
X-GitHub-Login: MatthewCash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After creating the second profile, when I launch either Thunderbird or Betterbird the profile manager asks which profile to start with and if I choose different profiles for each they can both be run at the same time and the data is different.

Are you doing anything special to manage your profiles? home-manager? And have you tried explicitly specifying the profile on the command line with `betterbird -P profile-name`?
