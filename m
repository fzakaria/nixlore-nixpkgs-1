From: "ArchercatNEO" <ArchercatNEO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot_4: compile with BuildID
Date: Mon, 28 Oct 2024 17:20:32 +0000
Message-ID: <351246.c2442185985@nixpkgs.nixlore.dev>
In-Reply-To: <351246@nixpkgs.nixlore.dev>
References: <351246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351246#issuecomment-2442185985
X-GitHub-Login: ArchercatNEO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais separateDebugInfo requires things to be compiled with a buildID which godot isn't. Currently the godot_4.debug output just has nothing in it. Could you merge the fix?
