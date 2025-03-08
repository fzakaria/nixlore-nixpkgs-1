From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_rzls_9.0.0-preview.25073.1_=E2=86=92_9.0.0-?= =?utf-8?q?preview.25156.2?=
Date: Sat, 08 Mar 2025 17:46:57 +0000
Message-ID: <388221.c2708414416@nixpkgs.nixlore.dev>
In-Reply-To: <388221@nixpkgs.nixlore.dev>
References: <388221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388221#issuecomment-2708414416
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting.  We must have broken something with `dotnet tool` dependencies.  You might be able to unblock yourself by adding it to the JSON manually.  I'll see if I can figure out what broke.
