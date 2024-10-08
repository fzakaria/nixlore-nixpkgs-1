From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.dotnet_{8,9}: ensure build can find the Swift overlay
Date: Tue, 08 Oct 2024 12:52:35 +0000
Message-ID: <346968.c2399764806@nixpkgs.nixlore.dev>
In-Reply-To: <346968@nixpkgs.nixlore.dev>
References: <346968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346968#issuecomment-2399764806
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I do dotnet_9 and sdk_9_0?

Yes, sorry, should be `{dotnet_9.sdk,sdk_9_0}`.  The binary version of 8 should also support AOT, so you could do `{dotnet_9.sdk,sdk_9_0,sdk_8_0}`.
