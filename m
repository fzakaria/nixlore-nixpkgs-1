From: "nmouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_curl-impersonate_0.8.0_=E2=86=92_0.8.2?=
Date: Tue, 03 Jun 2025 05:17:58 +0000
Message-ID: <369972.c2933477724@nixpkgs.nixlore.dev>
In-Reply-To: <369972@nixpkgs.nixlore.dev>
References: <369972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369972#issuecomment-2933477724
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GGG-KILLER: First and foremost, I am very sorry to hear about your medical situation. Your health should always be your first priority. Hopefully you can get some well-deserved rest and feel a bit better soon!

@dotlambda: I've opened a PR for yt-dlp to use the latest curl-impersonate: #413385. (Perhaps you saw that PR and that is what led you here to this discussion.) My PR has two downsides: it uses the upstream's binary release with `autoPatchelfHook` and it only works on x86_64-linux. However, impersonation for yt-dlp is currently broken for all platforms, so perhaps this interim fix is acceptable. (I can't commit to maintaining any packages because I don't have the time nor the access to platforms other than x86_64-linux, but I can offer some help.)
