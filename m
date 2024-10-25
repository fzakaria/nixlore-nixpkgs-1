From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: Disable failing test
Date: Fri, 25 Oct 2024 15:36:02 +0000
Message-ID: <338330.c2438146953@nixpkgs.nixlore.dev>
In-Reply-To: <338330@nixpkgs.nixlore.dev>
References: <338330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338330#issuecomment-2438146953
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this then. With the 6.12 kernel, Bcachefs should be able to handle timestamps correctly. Even if it didn't, that is no reason to disable a test as it's a "experimental" filesystem.
