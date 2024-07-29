From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gepetto-viewer: init at 5.1.0
Date: Mon, 29 Jul 2024 14:32:32 +0000
Message-ID: <324018.c2256108962@nixpkgs.nixlore.dev>
In-Reply-To: <324018@nixpkgs.nixlore.dev>
References: <324018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324018#issuecomment-2256108962
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks ! I can now load and display meshes on aarch64-darwin, but this require #325214 to load those meshes from example-robot-data. Here is a branch to test that: https://github.com/nim65s/nixpkgs/tree/pin310%2Bgepetto-viewer
