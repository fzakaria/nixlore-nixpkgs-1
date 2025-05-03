From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvdb_11: fix clang template erros
Date: Sat, 03 May 2025 09:04:44 +0000
Message-ID: <399141.c2848531335@nixpkgs.nixlore.dev>
In-Reply-To: <399141@nixpkgs.nixlore.dev>
References: <399141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399141#issuecomment-2848531335
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just successfully built blender from master with openvdb 12 using the following patch

@prusnak  Awasome, I will give it a try! If everything builds correctly, I agree we can drop openvdb_11.

---

Updated: I found that this upgrade was mentioned in the [Blender 4.4 Release](https://developer.blender.org/docs/release_notes/4.4/#compatibility), and I was able to build it with openvdb 12 on `x86_64-linux`
