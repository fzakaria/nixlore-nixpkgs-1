From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] edopro: 40.1.4 -> 41.0.2
Date: Sat, 26 Apr 2025 04:28:09 +0000
Message-ID: <400930.c2831831040@nixpkgs.nixlore.dev>
In-Reply-To: <400930@nixpkgs.nixlore.dev>
References: <400930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400930#issuecomment-2831831040
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I did some testing, this works. I'm not the biggest fan of the updating process tbh. Because I tried to delete just the `config.json` and it didn't download the new repo. So I had to delete the whole folder, which isn't really a good idea because we want to cache those images assets as long as possible so we don't get opened issues about ip bans. We're in a bad place tbh because we are stretching our limits since nixbld runs as root with what we can do in the user's home folder. We might just need to reach out to edo9000 again and ask what we need to delete to force a new repo download.
