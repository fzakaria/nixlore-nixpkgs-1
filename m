From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] clevis: 19 -> 20
Date: Mon, 01 Jul 2024 12:34:52 +0000
Message-ID: <294314.c2200028896@nixpkgs.nixlore.dev>
In-Reply-To: <294314@nixpkgs.nixlore.dev>
References: <294314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294314#issuecomment-2200028896
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's try again.

### 2024-07-08

- Migration to by-name worked fine.

### 2024-07-14 

- Tidying up ugly scripts
  - Somehow this mod causes the timeout loop
  - Yes, the code was basically a no-op! I fixed it via xargs
  - Somehow the usage of while generates a bug...

- I need to sleep!

### 2024-07-15

- strictDeps  fails

### 2024-07-22

- now let's hope clevis 20 works
