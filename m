From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] percona-server_8_0: fix compiling on darwin
Date: Mon, 28 Apr 2025 08:40:54 +0000
Message-ID: <401322.rc2063192667@nixpkgs.nixlore.dev>
In-Reply-To: <401322.patch.321d3dbbbdd5@nixpkgs.nixlore.dev>
References: <401322@nixpkgs.nixlore.dev> <401322.patch.321d3dbbbdd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401322#discussion_r2063192667
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/percona-server/libcpp-fixes.patch b/pkgs/servers/sql/percona-server/libcpp-fixes.patch
> @@ -0,0 +1,207 @@
> [...]
> ++   This program is distributed in the hope that it will be useful,
> ++   but WITHOUT ANY WARRANTY; without even the implied warranty of
> ++   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> ++   GNU General Public License, version 2.0, for more details.
> ++
> ++   You should have received a copy of the GNU General Public License
> ++   along with this program; if not, write to the Free Software
> ++   Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA 02110-1301  USA */

I'm not sure why the patch includes a license. How about using `fetchpatch` instead?
