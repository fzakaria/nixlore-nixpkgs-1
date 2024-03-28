From: "credmp" <credmp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hardware acceleration for Chromium fails while Vulkan and VA-API are available
Date: Thu, 28 Mar 2024 15:43:43 +0000
Message-ID: <299773.c2025533872@nixpkgs.nixlore.dev>
In-Reply-To: <299773@nixpkgs.nixlore.dev>
References: <299773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299773#issuecomment-2025533872
X-GitHub-Login: credmp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noted above that the new MS Teams seems to require webgpu to function correctly, it seems a lie. After a final hail-mary changing the user agent to a known entry, it will gladly load the new web ui... Still would like to solve the driver issue though.
