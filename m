From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `thinkfan` fails to run
Date: Thu, 04 Jul 2024 06:53:12 +0000
Message-ID: <324253.c2208246764@nixpkgs.nixlore.dev>
In-Reply-To: <324253@nixpkgs.nixlore.dev>
References: <324253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324253#issuecomment-2208246764
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> System monitors like btop show my cpu temperature just fine, so i don't know why thinkfan can't read them

There are several interfaces for reading the temperature sensor and controlling the fans. The one thinkfan uses by default is mostly relevant to older thinkpads, newer models such as the one you have yourself use a more streamlined on. You should read the example configuration from upstream: 

https://github.com/vmatare/thinkfan/blob/master/examples/thinkfan.yaml
