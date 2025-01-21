From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lvm2: put the profile scripts into `etc/profile.d`
Date: Tue, 21 Jan 2025 19:40:42 +0000
Message-ID: <373288.c2605589008@nixpkgs.nixlore.dev>
In-Reply-To: <373288@nixpkgs.nixlore.dev>
References: <373288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373288#issuecomment-2605589008
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following is broken on master but works here:

```
buildFHSEnv {
  name="test"; 
  targetPkgs=p: with p; [lvm2];
}
```
