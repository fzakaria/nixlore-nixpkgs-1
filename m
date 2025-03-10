From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_rzls_9.0.0-preview.25073.1_=E2=86=92_9.0.0-?= =?utf-8?q?preview.25156.2?=
Date: Mon, 10 Mar 2025 23:02:42 +0000
Message-ID: <388221.c2712039392@nixpkgs.nixlore.dev>
In-Reply-To: <388221@nixpkgs.nixlore.dev>
References: <388221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388221#issuecomment-2712039392
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tris203 I think I tracked down the problem, which was behaviour change in dotnet 9.0.2.  Fix is here #388841
