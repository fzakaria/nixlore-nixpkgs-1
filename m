From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xcbuild.xcrun: issues in fallback handling
Date: Thu, 27 Nov 2025 16:36:32 +0000
Message-ID: <376958.c3586723452@nixpkgs.nixlore.dev>
In-Reply-To: <376958@nixpkgs.nixlore.dev>
References: <376958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376958#issuecomment-3586723452
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry. That’s my mistake. I was trying in https://github.com/NixOS/nixpkgs/pull/445094 to add all of the missing settings needed by Swift Build. I saw the warning, but I assumed it was a deficiency in xcbuild. I was wrong. The setting is actually `PlatformFamilyDisplayName`. It should be in `SDKSettings.json`, which comes from the SDK, not `Info.plist`.

I opened https://github.com/NixOS/nixpkgs/pull/465669 to drop it.
