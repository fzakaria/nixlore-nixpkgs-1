From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init Modular Portable Service Layer, proof of concept
Date: Sun, 12 Nov 2023 22:09:05 +0000
Message-ID: <267111.c1807258089@nixpkgs.nixlore.dev>
In-Reply-To: <267111@nixpkgs.nixlore.dev>
References: <267111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267111#issuecomment-1807258089
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Rendered docs

(with broken links)

 <dl class="variablelist">
<dt>

 <a id="opt-services.abstract"></a>`services.abstract`
   <options.html#opt-services.abstract>

</dt>
<dd>
All services that are configured on the system.

*Type:*
lazy attribute set of (submodule)

*Default:*
`{ }`

*Declared by:*
<table border="0" summary="Simple list" class="simplelist">
<tr><td>
`
&lt;nixpkgs/nixos/modules/services/abstract/systemd.nix&gt;
 <https://github.com/NixOS/nixpkgs/blob/release-23.11/nixos/modules/services/abstract/systemd.nix>`
</td></tr>
<tr><td>
`
&lt;nixpkgs/nixos/modules/services/abstract/generic.nix&gt;
 <https://github.com/NixOS/nixpkgs/blob/release-23.11/nixos/modules/services/abstract/generic.nix>`
</td></tr>
</table>
</dd>
<dt>

 <a id="opt-services.abstract._name_.enable"></a>`services.abstract.&lt;name&gt;.enable`
   <options.html#opt-services.abstract._name_.enable>

</dt>
<dd>
Whether to enable the service. A service is enabled by default, because you took the effort to define its attribute.

*Type:*
boolean

*Default:*
`true`

*Declared by:*
<table border="0" summary="Simple list" class="simplelist">
<tr><td>
`
&lt;nixpkgs/nixos/modules/services/abstract/instance/generic.nix&gt;
 <https://github.com/NixOS/nixpkgs/blob/release-23.11/nixos/modules/services/abstract/instance/generic.nix>`
</td></tr>
</table>
</dd>
<dt>

 <a id="opt-services.abstract._name_.args"></a>`services.abstract.&lt;name&gt;.args`
   <options.html#opt-services.abstract._name_.args>

</dt>
<dd>
Arguments to pass to the `foreground.process` or `daemon.process`. In other words, these arguments are passed regardless of process manager choice.

*Type:*
list of (string or path convertible to it)

*Default:*
`[ ]`

*Declared by:*
<table border="0" summary="Simple list" class="simplelist">
<tr><td>
`
&lt;nixpkgs/nixos/modules/services/abstract/instance/generic.nix&gt;
 <https://github.com/NixOS/nixpkgs/blob/release-23.11/nixos/modules/services/abstract/instance/generic.nix>`
</td></tr>
</table>
</dd>
<dt>

 <a id="opt-services.abstract._name_.daemon.args"></a>`services.abstract.&lt;name&gt;.daemon.args`
   <options.html#opt-services.abstract._name_.daemon.args>

</dt>
<dd>
Arguments to pass to the `daemon.process`.

*Type:*
list of (string or path convertible to it)

*Default:*
`config.args`

*Declared by:*
<table border="0" summary="Simple list" class="simplelist">
<tr><td>
`
&lt;nixpkgs/nixos/modules/services/abstract/instance/generic.nix&gt;
 <https://github.com/NixOS/nixpkgs/blob/release-23.11/nixos/modules/services/abstract/instance/generic.nix>`
</td></tr>
</table>
</dd>
<dt>

 <a id="opt-services.abstract._name_.daemon.process"></a>`services.abstract.&lt;name&gt;.daemon.process`
   <options.html#opt-services.abstract._name_.daemon.process>

</dt>
<dd>
Path to an executable that launches a process in daemon mode.

*Type:*
string or path convertible to it

*Default:*
`config.process`

*Declared by:*
<table border="0" summary="Simple list" class="simplelist">
<tr><td>
`
&lt;nixpkgs/nixos/modules/services/abstract/instance/generic.nix&gt;
 <https://github.com/NixOS/nixpkgs/blob/release-23.11/nixos/modules/services/abstract/instance/generic.nix>`
</td></tr>
</table>
</dd>
<dt>

 <a id="opt-services.abstract._name_.foreground.args"></a>`services.abstract.&lt;name&gt;.foreground.args`
   <options.html#opt-services.abstract._name_.foreground.args>

</dt>
<dd>
Arguments to pass to the `foreground.process`.

*Type:*
list of (string or path convertible to it)

*Default:*
`config.args`

*Declared by:*
<table border="0" summary="Simple list" class="simplelist">
<tr><td>
`
&lt;nixpkgs/nixos/modules/services/abstract/instance/generic.nix&gt;
 <https://github.com/NixOS/nixpkgs/blob/release-23.11/nixos/modules/services/abstract/instance/generic.nix>`
</td></tr>
</table>
</dd>
<dt>

 <a id="opt-services.abstract._name_.foreground.process"></a>`services.abstract.&lt;name&gt;.foreground.process`
   <options.html#opt-services.abstract._name_.foreground.process>

</dt>
<dd>
Path to an executable that launches a process in foreground mode.

*Type:*
string or path convertible to it

*Default:*
`config.process`

*Declared by:*
<table border="0" summary="Simple list" class="simplelist">
<tr><td>
`
&lt;nixpkgs/nixos/modules/services/abstract/instance/generic.nix&gt;
 <https://github.com/NixOS/nixpkgs/blob/release-23.11/nixos/modules/services/abstract/instance/generic.nix>`
</td></tr>
</table>
</dd>
<dt>

 <a id="opt-services.abstract._name_.process"></a>`services.abstract.&lt;name&gt;.process`
   <options.html#opt-services.abstract._name_.process>

</dt>
<dd>
When this property is specified, it translates both to: `foreground.process` and `daemon.process`.

*Type:*
string or path convertible to it

*Declared by:*
<table border="0" summary="Simple list" class="simplelist">
<tr><td>
`
&lt;nixpkgs/nixos/modules/services/abstract/instance/generic.nix&gt;
 <https://github.com/NixOS/nixpkgs/blob/release-23.11/nixos/modules/services/abstract/instance/generic.nix>`
</td></tr>
</table>
</dd>
<dt>

 <a id="opt-services.abstract._name_.systemd.services"></a>`services.abstract.&lt;name&gt;.systemd.services`
   <options.html#opt-services.abstract._name_.systemd.services>

</dt>
<dd>
This module configures systemd services, with the notable difference that their unit names will be prefixed with the abstract service name.This option’s value is not suitable for reading, but you can define a module here that interacts with just the unit configuration in the host system configuration.

*Type:*
lazy attribute set of module

*Declared by:*
<table border="0" summary="Simple list" class="simplelist">
<tr><td>
`
&lt;nixpkgs/nixos/modules/services/abstract/instance/systemd.nix&gt;
 <https://github.com/NixOS/nixpkgs/blob/release-23.11/nixos/modules/services/abstract/instance/systemd.nix>`
</td></tr>
</table>
</dd>
 </dl>
