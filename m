From: "donottellmetonottellyou" <donottellmetonottellyou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `clang-tools_17` undefined variable
Date: Mon, 01 Apr 2024 20:40:32 +0000
Message-ID: <273744.c2030518953@nixpkgs.nixlore.dev>
In-Reply-To: <273744@nixpkgs.nixlore.dev>
References: <273744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273744#issuecomment-2030518953
X-GitHub-Login: donottellmetonottellyou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait what? What am I doing wrong here:

```
git ls-remote https://github.com/nixos/nixpkgs 23.11
7c6e3666e2040fb64d43b209b84f65898ea3095d        refs/tags/23.11
```

Oof, it looks like I was targeting the 23.11 *tag*, not the proper nixos *branch*:

```
git ls-remote https://github.com/nixos/nixpkgs nixos-23.11
219951b495fc2eac67b1456824cc1ec1fd2ee659        refs/heads/nixos-23.11
```

I officially feel like an idiot.

Yes, I had been checking the rev, and had been absentmindedly not noticing that it wasn't changing...

Posting this here so if anyone makes the same mistake (probably not) they see this.
