From: "tris203" <tris203@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_rzls_9.0.0-preview.25073.1_=E2=86=92_9.0.0-?= =?utf-8?q?preview.25156.2?=
Date: Sat, 08 Mar 2025 17:44:30 +0000
Message-ID: <388221.c2708413305@nixpkgs.nixlore.dev>
In-Reply-To: <388221@nixpkgs.nixlore.dev>
References: <388221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388221#issuecomment-2708413305
X-GitHub-Login: tris203
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For some reason powershell got removed from the dependencies. It's probably installed with `dotnet tool` I guess?
> 
> Could you check if running `fetch-deps` on the package without upgrading also removes it?

It does @corngood , with no changes just running a fetchdeps removes powershell:

![Image](https://github.com/user-attachments/assets/30b22593-d593-4799-82f3-8bba72b2a258)
