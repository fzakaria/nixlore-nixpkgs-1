From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] invidious: 2.20240825.2 -> 2.20241110.0
Date: Mon, 11 Nov 2024 23:35:29 +0000
Message-ID: <355279.c2469289365@nixpkgs.nixlore.dev>
In-Reply-To: <355279@nixpkgs.nixlore.dev>
References: <355279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355279#issuecomment-2469289365
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VM seems to run fine
![image](https://github.com/user-attachments/assets/40a593ad-bdff-45a9-8c6e-d93040140002)
(i assume my ip is blacklisted, since my instance in known by some)



> They [mention](https://github.com/iv-org/invidious/releases/tag/v2.20241110.0) a new dependency on `tzdata`, was that something we needed to include?

Judging by this line

https://github.com/iv-org/invidious/blob/98926047586154269bb269d01e3e52e60e044035/docker/Dockerfile#L36

it seems it is needed at runtime, not build time. In my minimal VM i find

![image](https://github.com/user-attachments/assets/6de3c759-2487-48ca-9bf1-62b5dabdffee)

But it would be nice to encode this explicitly in the nixos module if possible
