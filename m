From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_jextract_unstable-2024-03-13_=E2=86=92_=3F?= =?utf-8?q?=3F_(Something_JDK_23_compatible)?=
Date: Mon, 11 Nov 2024 22:33:29 +0000
Message-ID: <354591.c2469200118@nixpkgs.nixlore.dev>
In-Reply-To: <354591@nixpkgs.nixlore.dev>
References: <354591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354591#issuecomment-2469200118
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy also said:

> If you want to try updating jextract to the latest early access build and seeing if it’ll work on JDK 23 that would be great, and please do ping me for review! I can try to help if you run into any issues as well. I didn’t want to mark it as broken here but making sure we had the latest supported JDK and weren’t at risk of shipping an EOL one in 24.11 took priority. If we could get it fixed before the 24.11 release I’d be very happy.

Thanks!

When would I need to have a PR ready to make the 24.11 cutoff?  (My downstream project will be tracking `unstable` because I want the latest `libsecp256k1` which hasn't shown up in Nixpkgs yet)
