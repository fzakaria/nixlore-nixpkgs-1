From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: thinkfan: "thinkpad_acpi doesn't seem to support fan_control" when its enabled
Date: Tue, 27 May 2025 06:34:55 +0000
Message-ID: <395739.c2911279350@nixpkgs.nixlore.dev>
In-Reply-To: <395739@nixpkgs.nixlore.dev>
References: <395739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395739#issuecomment-2911279350
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's simply that your model doesn't expose the /proc/acpi/ibm/fan interface that thinkfan uses to control the fans.
There are other interfaces, see [thinkfan.yaml](https://github.com/vmatare/thinkfan/blob/40ecf15f914e068e9a68e6192865d91f32fe8e99/examples/thinkfan.yaml#L125).
