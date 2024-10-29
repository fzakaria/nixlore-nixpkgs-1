From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: 8.10 -> 8.10.2
Date: Tue, 29 Oct 2024 08:26:32 +0000
Message-ID: <351437.c2443551252@nixpkgs.nixlore.dev>
In-Reply-To: <351437@nixpkgs.nixlore.dev>
References: <351437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351437#issuecomment-2443551252
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've looked into the conflict. 24.05 is still on Gradle 8.7 and updating it to 8.10.2 requires more changes than just updating the version. I think we should leave it like it is and wait for 24.11.
