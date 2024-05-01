From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace opencflite with CoreFoundation from Swift
Date: Wed, 01 May 2024 23:30:32 +0000
Message-ID: <308342.c2089286866@nixpkgs.nixlore.dev>
In-Reply-To: <308342@nixpkgs.nixlore.dev>
References: <308342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308342#issuecomment-2089286866
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the release notes for that release, opencflite has cherry-picked some changes from newer versions including 1153.18. I don’t think its version corresponds exactly to Apple’s.

Can you elaborate on the need for swift-corelibs-foundation? Darwin doesn’t use swift-corelibs-foundation anymore. It’s from 2018 and probably won’t be updated.
