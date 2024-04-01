From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `clang-tools_17` undefined variable
Date: Mon, 01 Apr 2024 10:09:55 +0000
Message-ID: <273744.c2029524283@nixpkgs.nixlore.dev>
In-Reply-To: <273744@nixpkgs.nixlore.dev>
References: <273744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273744#issuecomment-2029524283
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@donottellmetonottellyou, you're actually facing the same issue the original author did, i.e. you're using too old Nixpkgs.

`7c6e3666e2040fb64d43b209b84f65898ea3095d` is from Nov 29, 2023 - I'm guessing at some point you've just updated `name` inside the call to `fetchGit`, but it's `rev` which matters the most there.
