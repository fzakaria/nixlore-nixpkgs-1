From: "RohanHart" <RohanHart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-6.2.3.2056: Schedule shows no events
Date: Wed, 04 Dec 2024 09:26:02 +0000
Message-ID: <347874.c2516671426@nixpkgs.nixlore.dev>
In-Reply-To: <347874@nixpkgs.nixlore.dev>
References: <347874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347874#issuecomment-2516671426
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears to be related to the `ZoomWebviewHost` which was patched to run in affe201a2a247d0661c4c47653e98730301d30bd as before that fix the calendar section just shows a loading spinner. The `*** stack smashing detected ***: terminated` errors are no longer showing so potentially while ZoomWebviewHost can be executed it still has issues.
