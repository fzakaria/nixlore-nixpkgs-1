From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] voicevox: init at 0.20.0
Date: Fri, 14 Jun 2024 17:34:38 +0000
Message-ID: <319403.c2168475845@nixpkgs.nixlore.dev>
In-Reply-To: <319403@nixpkgs.nixlore.dev>
References: <319403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319403#issuecomment-2168475845
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, before I add `free = false`: the CI seems to run fine
![image](https://github.com/NixOS/nixpkgs/assets/62384384/b10c1c1c-25cc-4abb-912c-4c07b3b01a4b)

I didn't wait out `aarch64-darwin`, but I assume it's gonna build fine.
