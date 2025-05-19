From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: Minor fixes to .desktop file
Date: Mon, 19 May 2025 18:39:54 +0000
Message-ID: <408735.c2891958203@nixpkgs.nixlore.dev>
In-Reply-To: <408735@nixpkgs.nixlore.dev>
References: <408735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408735#issuecomment-2891958203
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see it similarly. The mime type is a great addition, but I would drop the change of the desktop name. The Wayland application ID is the `com.example.myapp` which is something different from the desktop name, no? As @autrimpo asks, is there any benefit to the lowercase “part” of the Wayland application ID in the desktop name?
