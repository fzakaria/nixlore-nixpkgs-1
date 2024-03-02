From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sdkmanager package bug: ANDROID_HOME environment variable is not set correctly
Date: Sat, 02 Mar 2024 05:34:21 +0000
Message-ID: <292695.c1974326005@nixpkgs.nixlore.dev>
In-Reply-To: <292695@nixpkgs.nixlore.dev>
References: <292695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292695#issuecomment-1974326005
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is expected. You need to set ANDROID_HOME to tell it where you want to install sdk.
