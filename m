From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: fix update script
Date: Sun, 10 Dec 2023 11:30:11 +0000
Message-ID: <273323.c1848937980@nixpkgs.nixlore.dev>
In-Reply-To: <273323@nixpkgs.nixlore.dev>
References: <273323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273323#issuecomment-1848937980
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue as reported by @makefu for the last update #271410
```bash
...ew/pr-273323]$ ./results/metasploit/bin/msfconsole 
Metasploit tip: Tired of setting RHOSTS for modules? Try globally setting it 
with setg RHOSTS x.x.x.x
/nix/store/dx6hc6156f31d355akpzn0w88d4379km-metasploit-framework-6.3.46/share/msf/lib/msf/core/framework.rb:88:in `initialize': undefined method `_install_global_resolver' for Rex::Socket:Module (NoMethodError)
	from /nix/store/dx6hc6156f31d355akpzn0w88d4379km-metasploit-framework-6.3.46/share/msf/lib/msf/base/simple/framework.rb:71:in `new'
	from /nix/store/dx6hc6156f31d355akpzn0w88d4379km-metasploit-framework-6.3.46/share/msf/lib/msf/base/simple/framework.rb:71:in `create'
	from /nix/store/dx6hc6156f31d355akpzn0w88d4379km-metasploit-framework-6.3.46/share/msf/lib/msf/ui/console/driver.rb:93:in `initialize'
	from /nix/store/dx6hc6156f31d355akpzn0w88d4379km-metasploit-framework-6.3.46/share/msf/lib/metasploit/framework/command/console.rb:66:in `new'
	from /nix/store/dx6hc6156f31d355akpzn0w88d4379km-metasploit-framework-6.3.46/share/msf/lib/metasploit/framework/command/console.rb:66:in `driver'
	from /nix/store/dx6hc6156f31d355akpzn0w88d4379km-metasploit-framework-6.3.46/share/msf/lib/metasploit/framework/command/console.rb:54:in `start'
	from /nix/store/dx6hc6156f31d355akpzn0w88d4379km-metasploit-framework-6.3.46/share/msf/lib/metasploit/framework/command/base.rb:82:in `start'
	from /nix/store/dx6hc6156f31d355akpzn0w88d4379km-metasploit-framework-6.3.46/share/msf/msfconsole:23:in `<main>'
```
