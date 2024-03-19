From: "sleyfuse" <sleyfuse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gamescope: Does not work with lutris
Date: Tue, 19 Mar 2024 22:26:03 +0000
Message-ID: <292620.c2008263050@nixpkgs.nixlore.dev>
In-Reply-To: <292620@nixpkgs.nixlore.dev>
References: <292620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292620#issuecomment-2008263050
X-GitHub-Login: sleyfuse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't experienced any issues, however I did notice there was an issue with vkCreateDevice obtaining a high priority queue so not sure if the niceness actually is working, but it bypassed the error and gamescope doesn't state that it doesn't have cap_sys_nice... This could be due to my use of chaotic nyx mesa_git or my older polaris card.
