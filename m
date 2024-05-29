From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] android-studio-full: init
Date: Wed, 29 May 2024 07:40:24 +0000
Message-ID: <315233.c2136744827@nixpkgs.nixlore.dev>
In-Reply-To: <315233@nixpkgs.nixlore.dev>
References: <315233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315233#issuecomment-2136744827
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason AS is really stupid about not automatically populating ANDROID_SDK_ROOT automatically everywhere. Projects created will use it though.

Example

![image](https://github.com/NixOS/nixpkgs/assets/369111/8aff32b5-0d34-4900-ae91-cea5274f929c)
