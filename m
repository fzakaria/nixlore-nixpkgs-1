From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discourse fails to build (discourse-assets)
Date: Tue, 08 Oct 2024 00:14:04 +0000
Message-ID: <346094.c2398252618@nixpkgs.nixlore.dev>
In-Reply-To: <346094@nixpkgs.nixlore.dev>
References: <346094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346094#issuecomment-2398252618
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be fixed by #337360 (tested by cherry-picking b3dd92e2139a75c79d996f6758681eee83da6672 onto master).
