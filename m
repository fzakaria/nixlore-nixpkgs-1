From: "xieve" <xieve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SearXNG service: Categories are always alphabetically sorted
Date: Sat, 02 Mar 2024 17:58:50 +0000
Message-ID: <292648.c1974865429@nixpkgs.nixlore.dev>
In-Reply-To: <292648@nixpkgs.nixlore.dev>
References: <292648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292648#issuecomment-1974865429
X-GitHub-Login: xieve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The categories should be in the order they are specified in the config file.
> 
> Are you sure this is the intended effect? AFAIK the objects in JSON are unordered, so it shouldn't matter in which order you write the name/value pairs.

Yes, I am sure. I am not sure why, maybe dicts in YAML are supposed to be ordered? Anyway, they are ordered when they are parsed from YAML into a JS object, and this is the way I had set it up before:

```yaml
categories_as_tabs:
  general:
  images:
  videos:
  news:
  map:
  it:
  science:
  files:
 ```
 
![image](https://github.com/NixOS/nixpkgs/assets/20223093/747af05b-c70e-4a74-9378-bc49ecda3a5d)
