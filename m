From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marcel: init at 0.22.2
Date: Tue, 13 Feb 2024 09:56:19 +0000
Message-ID: <267461.r1877338934@nixpkgs.nixlore.dev>
In-Reply-To: <267461@nixpkgs.nixlore.dev>
References: <267461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267461#pullrequestreview-1877338934
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks good -- minor issue with setuptools, it should not get propagated as it is just used to build the package and the substituteInPlace is not needed as python3 is already in the path.

validated maintainer info matches:
```
curl -s https://api.github.com/users/KUD-00|jq '{name,github:.login,githubId:.id}'
```
